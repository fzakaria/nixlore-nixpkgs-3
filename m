From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: fix ordering cycle with a separate /var
Date: Mon, 28 Dec 2026 07:33:09 +0000
Message-ID: <591255.rc5071415077@nixpkgs.nixlore.dev>
In-Reply-To: <591255.rc5069236633@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev> <591255.rc5069236633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255#discussion_r5071415077
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228073309.Pj0WoxQSYSj2TUn9eoigvX13Bm0Zm2sprJ2ZLQ0Yyp8@z>

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -87,11 +86,9 @@ fn run() -> Result<()> {
>      import_ids(&args)?;
>      import_subids(&args)?;
> 
> -    // Creating userborn's state directory marks the import as done. Only
> -    // create it after a successful import so failed runs are retried on
> -    // the next boot.
> -    create_dir_recursive(Path::new(USERBORN_STATE), 0o755)?;

This is now the same dir as line 84 above here, so we only need to create one dir.
