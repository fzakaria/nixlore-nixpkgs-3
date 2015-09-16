From: "tomjridge" <tomjridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml packaging seems broken e.g. ocsigen
Date: Wed, 16 Sep 2015 10:56:01 +0000
Message-ID: <9749.c140705814@nixpkgs.nixlore.dev>
In-Reply-To: <9749@nixpkgs.nixlore.dev>
References: <9749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9749#issuecomment-140705814
X-GitHub-Login: tomjridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make test.opt works ok (I think it did before).

Your change almost works. The following does work for me:

```
  wrapProgram $out/bin/ocsigenserver \
    --prefix CAML_LD_LIBRARY_PATH : "${mkpath ocaml_ssl "ssl"}:${mkpath ocaml_lwt "lwt"}:${mkpath ocamlnet "netsys"}:${mkpath ocamlnet "netstring"\
}:${mkpath ocaml_pcre "pcre"}:${mkpath cryptokit "cryptokit"}:${mkpath ocaml_sqlite3 "sqlite3"}"                                                   
  '';
```

(I've added sqlite3)

But this approach seems a bit haphazard - you have to guess which ocaml libs are necessary and fix up the CAML_LD_LIBRARY_PATH. Wouldn't it be better to somehow have each module add the path to CAML_LD_LIBRARY_PATH?
