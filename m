From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 10:29:41 +0000
Message-ID: <88517.rc429534453@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429534453
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/src/main.rs b/nixos/modules/programs/command-not-found/rust/src/main.rs
> @@ -0,0 +1,47 @@
> [...]
> +use rusqlite::{params, Connection, Result};
> +
> +mod config;
> +
> +fn query_packages(system: &str, program: &str) -> Result<Vec<String>> {
> +    let conn = Connection::open(config::DB_PATH)?;
> +    let mut stmt = conn.prepare("select package from Programs where system = ? and name = ?;")?;
> +    let iter = stmt.query_map(params![system, program], |row| { row.get(0) })?;

If you know the name of the column, you could use `row.get("columnname")`.
