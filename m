From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Nix on OS X
Date: Tue, 13 Sep 2016 13:32:21 +0000
Message-ID: <18506.c246681886@nixpkgs.nixlore.dev>
In-Reply-To: <18506@nixpkgs.nixlore.dev>
References: <18506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-246681886
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixy sadly there's not much beyond "read the code" right now. 
In the meantime, here's a high-level overview that I should flesh out and stick into pkgs/stdenv/darwin/readme.md or something:

The darwin stdenv is built primarily from a combination of opensource.apple.com official Apple source releases, except when a pre-existing Nix package already handles the functionality in a smooth manner. The goal is to retain as much purity as possible, and also to be as similar as possible to the Linux stdenv to minimize the number of conditional behavior in downstream packages (i.e., I don't want every package to have an `if stdenv.isDarwin then ... else ...` in it). A consequence of these goals is that we don't use the BSD utilities in our stdenv, but instead stick to the GNU coreutils that we use elsewhere in Nix because they have slightly different combinations of command-line parameters and would result in more complicated conditional builds down the line. On the other hand, we do use Apple's xnu (kernel) and libc headers because those are the only ones that work on the platform.

The effort would be far simpler than it is today if these weren't true:
1. Apple's source releases almost never build outside of Apple. Either they contain redacted code (some parts of xnu, dyld, etc.) or Apple just doesn't care about ensuring that their stuff builds outside. There's an existing effort to get many of them to build by Sam Marshall, at https://github.com/samdmarshall/OSXPrivateSDK, but we don't use that directly because they don't really track where components of the private SDK came from and it's fairly monolithic (just like all Apple "SDKs").
2. Even if you can coax Apple source releases to build, they often rely on tools that have no public source available, and can't be downloaded easily, like `xcodebuild`. For this reason, we sometimes build some of the Apple source releases ourselves (i.e., invoke `cc` directly a bunch of times on each source file). That's obviously not sustainable but nobody's gotten around to plugging in a proper open source build tool yet, and we don't want the whole stdenv to depend on Xcode.

Because building a lot of these releases is either painful or very difficult, we often skip a complete build and instead cobble together headers from the packages. You'll find that the `xnu` and `Libc` builds work that way, for example (although I do have an unreleased `xnu` expression that builds a full kernel), but the goal is to get more of them to build directly rather than produce a set of hacky headers, because it'll improve purity. Unfortunately some of the builds rely on unreleased Apple projects like their "platform expert" project or `launchd`, which they stopped releasing after 10.10. Because of that, there are occasional hacks in the builds that pull in headers from older Apple releases (they never take anything down, so if they used to release `launchd`, we just pull in that header). We also submit radars asking that they release more code, but they're usually ignored.

The majority of the Apple-specific stdenv code is in https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix or in https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/default.nix. Also note that I recently made a few changes in staging so you might want to look at that branch instead.

To be covered: how we handle stuff that needs Apple-specific libraries frameworks, where/why impurity creeps in, how the sandbox fits in, and my vision of the general direction we should be heading in.

Actually impure things today:
1. All frameworks except for some limited uses of SystemConfiguration.framework and CoreFoundation.framework
2. libSystem.dylib (this can be reduced and possibly eliminated eventually with careful building)
3. dyld. This might have been reduced/eliminated prior to SIP, but now the xnu kernel hardcodes the expected path to dyld and makes it impossible for us to use a custom one. There might be workarounds, but it seems unlikely.
