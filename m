From: "redfish64" <redfish64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 23 Jan 2019 12:08:03 +0000
Message-ID: <53901.rc250167182@nixpkgs.nixlore.dev>
In-Reply-To: <53901.rc250064586@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.rc250064586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r250167182
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +112,74 @@ def write_entry(profile, generation, machine_id):
> [...]
> +        os.unlink(kernel_param_file)
> +
> +def sign_path(src, output):
> +    subprocess.check_call([
> +        "@sbsigntool@/bin/sbsign",
> +        "--key", "@signingKey@",
> +        "--cert", "@signingCertificate@",
> +        "--output", output,

I rolled my own version of this using the same sources and ran into a problem that if the disk fills up while sbsign is writing it's output, it will return 0 (success) regardless (you can try this out by making a small ramdisk and telling sbsign to output to it). This is a big problem, because:
 
a) Since each efi now contains its own separate initrd and by default old versions aren't cleaned up, the boot disk can fill up quite quickly, and
b) The code signs *all* versions. So as soon as the disk does fill up, all remaining generations to be processed are also mangled silently by sbsign.

This causes the boot process to have appeared to work, but result in system where several, possibly all generations are unbootable. 

I'd recommend adding the following after the sbsign command to verify the binary was signed correctly before moving on:

    subprocess.check_call([
        "@sbsigntool@/bin/sbverify",
        "--cert", "@signingCertificate@",
        output
    ])

This way the process will error out, and the user will at least get some sort of indication that something went wrong.
