From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Use systemd-tmpfiles to manage /etc symlinks
Date: Fri, 28 Sep 2018 19:57:15 +0000
Message-ID: <47453.c425548750@nixpkgs.nixlore.dev>
In-Reply-To: <47453@nixpkgs.nixlore.dev>
References: <47453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453#issuecomment-425548750
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 You're right, this branch does not try to match the level of pseudo-atomicity of the current `/etc/static` approach, primarily because that would have been harder to do and I just wanted a simple proof-of-concept.

Here's an outline for a more aggressive change that would allow atomic update of everything on the system at once:

When building a NixOS configuration, generate a squashfs image that contains all the files that need to be placed anywhere on the filesystem when activating the configuration, including `/etc` and `/run/wrappers/bin`. The squashfs image can represent permissions and ownership as needed, using the `mksquashfs -pf` option.

Activation then proceeds in three steps:

1. For every non-directory `p` in the new image, ensure symlinks exist from `/` to `/run/filesystem-overlay/`. If `p` doesn't exist in the previous running image, attempts to follow the new symlink will fail, which is "almost atomic".
2. Atomic update `/run/filesystem-overlay` to refer to the new squashfs image. (This might mean an atomic symlink, or I don't know, maybe some trick with `mount --move`?)
3. Delete all symlinks whose targets are in `/run/filesystem-overlay` but which no longer exist, as well as their now-empty parent directories. Since the link targets disappeared atomically in step two, this step is also "almost atomic".

The actions needed for steps 1 and 3 can be computed before applying any changes: As step 0, generate a `tmpfiles.d` snippet that can be applied first with `systemd-tmpfiles --create` to implement step 1, and then again with `systemd-tmpfiles --remove` to implement step 3. That keeps the "almost atomic" sections as short as possible.

When building a read-only NixOS system image, the above squashfs can just be made part of the final image, skipping all the symlink-management steps.

And @arianvp, I am certainly in favor of a tracking issue for these kinds of ideas. I have NixOS modules locally here for building a read-only NixOS root filesystem in a squashfs, and also for doing the stage-1 initrd using systemd instead of heaps of shell scripts; both work in my limited use cases, but I'm sure they have major flaws for use cases I haven't considered, so I figured I'd sort out things like this issue before trying to upstream that stuff. I'm happy to chat about what I did so far though!
