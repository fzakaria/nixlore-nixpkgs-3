From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-safeupdate: init at 1.2
Date: Mon, 10 Jun 2019 23:07:03 +0000
Message-ID: <62907.rc292224716@nixpkgs.nixlore.dev>
In-Reply-To: <62907.r247886766@nixpkgs.nixlore.dev>
References: <62907@nixpkgs.nixlore.dev> <62907.r247886766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62907#discussion_r292224716
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg-safeupdate.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -D safeupdate.so -t $out/lib
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple extension to PostgreSQL that requires criteria for UPDATE and DELETE";
> +    homepage    = https://github.com/eradman/pg-safeupdate;
> +    maintainers = [ maintainers.steve-chavez ];
> +    platforms   = platforms.linux;

```suggestion
    platforms   = postgresql.meta.platforms;
```
