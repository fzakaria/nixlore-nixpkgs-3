From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-init: clear stale /.bin.tmp when migrating /bin, see #603960
Date: Mon, 28 Dec 2026 00:08:48 +0000
Message-ID: <606943.rc5069216498@nixpkgs.nixlore.dev>
In-Reply-To: <606943.patch.a4cf60db237d@nixpkgs.nixlore.dev>
References: <606943@nixpkgs.nixlore.dev> <606943.patch.a4cf60db237d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606943#discussion_r5069216498
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
> @@ -202,6 +211,46 @@ mod tests {
> [...]
> +        );
> +        assert!(!prefix.path().join(".bin.tmp").exists());
> +        Ok(())
> +    }
> +
> +    #[test]
> +    fn binsh_clears_stale_tmp_dir() -> Result<()> {
> +        for bin_is_dir in [true, false] {

For next time: it's much cleaner IMO to have a helper function that accepts this bool and you call it twice.
