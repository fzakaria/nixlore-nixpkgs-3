From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/timezone: port to python
Date: Wed, 04 Dec 2019 00:11:33 +0000
Message-ID: <74858.rc353489667@nixpkgs.nixlore.dev>
In-Reply-To: <74858.patch.07be58088927@nixpkgs.nixlore.dev>
References: <74858@nixpkgs.nixlore.dev> <74858.patch.07be58088927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74858#discussion_r353489667
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/timezone.nix b/nixos/tests/timezone.nix
> @@ -1,45 +1,53 @@
> [...]
> -      my @dateResult = $machine->execute('date -d @0 "+%Y-%m-%d %H:%M:%S"');
> -      $dateResult[1] eq "1970-01-01 01:00:00\n" or die "Timezone seems to be wrong";
> +      machine.wait_for_unit("dbus.socket")
> +      machine.fail("timedatectl set-timezone Asia/Tokyo")
> +      date_result = machine.succeed('date -d @0 "+%Y-%m-%d %H:%M:%S"')
> +      assert (
> +          date_result == "1970-01-01 01:00:00\n"
> +      ), "Timezone seems to be wrong"

The linter complains here:
```
⇒  nix-build nixos/tests/timezone.nix -A timezone-static    
these derivations will be built:
  /nix/store/q7dwy5fkiahdv9q65c17pzgh90aqxppj-nixos-test-driver-timezone-static.drv
  /nix/store/769fsp2qh581h181ffg09n6dlb0pxmn2-vm-test-run-timezone-static.drv
building '/nix/store/q7dwy5fkiahdv9q65c17pzgh90aqxppj-nixos-test-driver-timezone-static.drv'...
--- /nix/store/q0z2dazvilyzyk57sw0y4fcfw80zmf3x-nixos-test-driver-timezone-static/test-script   2019-12-04 00:10:57.981288 +0000
+++ /nix/store/q0z2dazvilyzyk57sw0y4fcfw80zmf3x-nixos-test-driver-timezone-static/test-script   2019-12-04 00:10:58.142654 +0000
@@ -1,7 +1,5 @@
 machine.wait_for_unit("dbus.socket")
 machine.fail("timedatectl set-timezone Asia/Tokyo")
 date_result = machine.succeed('date -d @0 "+%Y-%m-%d %H:%M:%S"')
-assert (
-    date_result == "1970-01-01 01:00:00\n"
-), "Timezone seems to be wrong"
+assert date_result == "1970-01-01 01:00:00\n", "Timezone seems to be wrong"

would reformat /nix/store/q0z2dazvilyzyk57sw0y4fcfw80zmf3x-nixos-test-driver-timezone-static/test-script
Oh no! 💥 💔 💥
1 file would be reformatted.
builder for '/nix/store/q7dwy5fkiahdv9q65c17pzgh90aqxppj-nixos-test-driver-timezone-static.drv' failed with exit code 1
cannot build derivation '/nix/store/769fsp2qh581h181ffg09n6dlb0pxmn2-vm-test-run-timezone-static.drv': 1 dependencies couldn't be built
error: build of '/nix/store/769fsp2qh581h181ffg09n6dlb0pxmn2-vm-test-run-timezone-static.drv' failed
```
