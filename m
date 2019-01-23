From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 23 Jan 2019 06:54:10 +0000
Message-ID: <53901.rc250072697@nixpkgs.nixlore.dev>
In-Reply-To: <53901.rc250064586@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.rc250064586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r250072697
X-GitHub-Login: Mic92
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

If that is not possible the not-signed efi stub should be moved to the temporary directory too.
