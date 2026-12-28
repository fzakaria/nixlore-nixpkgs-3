From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: keep previous-userborn.json in passwordFilesLocation
Date: Mon, 28 Dec 2026 00:14:10 +0000
Message-ID: <591255.rc5069236633@nixpkgs.nixlore.dev>
In-Reply-To: <591255.patch.ee1c3de64210@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev> <591255.patch.ee1c3de64210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255#discussion_r5069236633
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228001410.0kEzzEwdAg6d0mDEiHS95Hy6nRwlZd9NZCAZ1bCB8eg@z>

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -87,11 +86,9 @@ fn run() -> Result<()> {
>      import_ids(&args)?;
>      import_subids(&args)?;
> 
> -    // Creating userborn's state directory marks the import as done. Only
> -    // create it after a successful import so failed runs are retried on
> -    // the next boot.
> -    create_dir_recursive(Path::new(USERBORN_STATE), 0o755)?;

I think we might want to keep this around if the user configures another location than /etc to store the password files.
