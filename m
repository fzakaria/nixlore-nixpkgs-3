From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 10:26:55 +0000
Message-ID: <88517.rc429534328@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429534328
X-GitHub-Login: puzzlewolf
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

```suggestion
    Connection::open(config::DB_PATH)?
        .prepare("select package from Programs where system = ? and name = ?;")?
        .query_map(params![system, program], |row| row.get(0))?
        .collect::<Result<Vec<String>>>()
```
This is more idiomatic :)

No need to manually assemble the vector, `Iteratror::collect` turns an iterator into a collection. For example, an it collects iterator of `T`s into a `Vec<String>`, as long as there is an implementation of the `From` Trait from `T` to `String`. Here, we turn an iterator of `rustsql::Result<T>` into one `Result<Vec<String>>`. If there were multiple errors, this contains only the first one, just like your implementation. (See the [documentation](https://doc.rust-lang.org/std/iter/trait.Iterator.html#method.collect) for a detailed explanation.)
