From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sun, 24 May 2020 16:18:22 +0000
Message-ID: <88517.rc429652275@nixpkgs.nixlore.dev>
In-Reply-To: <88517.rc429534328@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.rc429534328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429652275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/src/main.rs b/nixos/modules/programs/command-not-found/rust/src/main.rs
> @@ -0,0 +1,47 @@
> [...]
> +    let conn = Connection::open(config::DB_PATH)?;
> +    let mut stmt = conn.prepare("select package from Programs where system = ? and name = ?;")?;
> +    let iter = stmt.query_map(params![system, program], |row| { row.get(0) })?;
> +    let mut pkgs: Vec<String> = vec![];
> +    for pkg in iter {
> +        pkgs.push(pkg?);
> +    }
> +    Ok(pkgs)

applied.
