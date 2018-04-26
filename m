From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Thu, 26 Apr 2018 02:41:42 +0000
Message-ID: <39392.c384495031@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-384495031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- What kind of patches are there?
    + Critical fixes until a new version is released
        * CVEs
        * critical errors (data corruption, crashes making software unusable)
        * build fixes (library compatibility)
    + Nix specific patches ([adding Nix store to sandbox paths](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gnome-desktop/bubblewrap-paths.patch))
    + Potentially upstreamable patches needed for Nix (introducing a [new environment variable](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/dleyna-core/0001-Search-connectors-in-DLEYNA_CONNECTOR_PATH.patch))
    + Other patches ([evince recentListSize patch](https://github.com/NixOS/nixpkgs/blob/7673593c85623fa7065ea7ef56bcd0a50f2fbea1/pkgs/desktops/gnome-3/core/evince/default.nix#L42-L45)) – we probably should not have these in nixpkgs
- When do I come across patches and what do I expect?
    + When updating a package
        * For Nix specific patches: a detailed description of why it is needed
        * For other patches: upstream bug where can I track its merge status
    + When cleaning up nixpkgs
        * The same but the need for understanding is stronger, maybe in-tree explanations for all the patches
    + When reviewing a PR
        * Info that will make future maintenance easier, same as above
- Where do patches come from?
    + Upstream VCS/patches in bug tracker marked as pushed – these are probably safe and can be removed in the next update
    + Upstream bug tracker, patches not yet merged – patch might not be safe, might not get merged, might not apply cleanly after update
    + Downstream­ (us) – full control, probably should not be used for other things than Nix specific patches
    + Downstream ­(other distributions) – no control but probably will be kept up to date, should be used only when there is no upstream source
- What do we need structure for?
    + CVE tracking
        * We should ask vulnix people if they want it
    + Tool for assisted reviews
        * Probably not worth it, comments are good enough
    + Enforced expectations as above
        * The hardest part is making sure what the patch does and that cannot be automated
        * Attribute checking might be relatively easy to implement to ofborg
        * If we want to enforce something, we should come up with a policy

To sum up this quick brain dump, I do not think it makes much sense for anything other than CVEs tracking. The structure would be useful for automatically checking if patches have info maintainers will need but policy will need to be prepared first.

------

Regarding the syntax, the following is quite nice:

```nix
{
  patches = [
    (fetchurl {
      meta = {
        description = "darwin linker arguments";
        bug = https://bugzilla.gnome.org/show_bug.cgi?id=794326;
      };
      url = https://bugzilla.gnome.org/attachment.cgi?id=369680;
      sha256 = "11v8fhpsbapa04ifb2268cga398vfk1nq8i628441632zjz1diwg";
    })
  ];
```

The `cve` field could also be a list.

------

Example policy:


`patches` field can contain only:
- critical fixes
    + obtained via `fetchurl`/`fetchpatch` from upstream issue tracker/VCS
    + having `meta.bug` attribute pointing to bug report tracking the patch
    + having `meta.description` attribute describing why the patch is needed
- Nix specific patches
    + local files
    + preceded by a comment describing why the patch is needed
    + for larger patches, brief overview would be also nice
- Potentially upstreamable patches needed for Nix
    + will need to be send to a upstream bug tracker
    + obtained same as the critical fixes
- No other types of patches are allowed
    + If you want your document viewer to show more items in the menu, use override and patch it locally
    + If upstream [wants us to patch other projects](https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184234703) and they did not send the patches upstream, they can go to hell

Issues:

- What if there is no upstream bug tracker
    + site down
    + patches only accepted by a private e-mail
- What if the patch does not apply?
    + needs to be backported
- People are lazy, sending all their patches upstream is extra work (but it will save us work in the long run)
