From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Thu, 12 Jul 2018 20:30:44 +0000
Message-ID: <43430.c404640810@nixpkgs.nixlore.dev>
In-Reply-To: <43430@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#issuecomment-404640810
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gleber `nox-review` is showing some packages as failing (e.g. `hex2nix` itself). That package specifically has [no version bounds](https://github.com/erlang-nix/hex2nix/blob/master/rebar.config) on its dependencies and it seems that rebar3 will attempt to update its dependencies (`erlware-commons` in this case) to the latest version (which isn't yet in `hex-packages.nix`).

Do you know if it's expected behaviour that rebar3 wants non-constrained packages to be the latest version?

I'm currently generating an updated `hex-packages.nix`, but the process is failing every few minutes with a TLS error. Seems like it picks up again when using the `-c` flag though.

**Edit**: Hmm, nope, it doesn't pick up where it left off. It seems to always fail on the same package:

```
Fetching phoenix_jsroutes 0.0.4 details from hex.pm.

=ERROR REPORT==== 12-Jul-2018::22:35:23 ===
SSL: hello: ssl_alert.erl:88:Fatal error: internal error
escript: exception error: no case clause matching
                 {error,{conn_failed,{error,{tls_alert,"internal error"}}}}
  in function  h2n_fetcher:get_app_detail_from_hex_pm/1 (/build/source/_build/default/lib/hex2nix/src/h2n_fetcher.erl, line 175)
  in call from h2n_fetcher:decorate_app/2 (/build/source/_build/default/lib/hex2nix/src/h2n_fetcher.erl, line 146)
  in call from lists:filtermap/2 (lists.erl, line 1317)
  in call from h2n_fetcher:update_with_information_from_hex_pm/3 (/build/source/_build/default/lib/hex2nix/src/h2n_fetcher.erl, line 66)
  in call from hex2nix:do_main/1 (/build/source/_build/default/lib/hex2nix/src/hex2nix.erl, line 103)
  in call from escript:run/2 (escript.erl, line 760)
  in call from escript:start/1 (escript.erl, line 277)
  in call from init:start_em/1
```

Going to investigate that in hex2nix now.

**Second edit**: Investigation in a `rebar3 shell` in `hex2nix` reveals that apparently any connection to `hex.pm` fails:

```erlang
5> ibrowse:send_req("https://hex.pm/api/packages/soap"
                   , [{"User-Agent", "hex2nix"}, {"Accept", "application/json"}]
                   , get
                   , []
                   , h2n_util:get_ibrowse_http_env()).

=ERROR REPORT==== 12-Jul-2018::22:51:02 ===
SSL: hello: ssl_alert.erl:88:Fatal error: internal error
{error,{conn_failed,{error,{tls_alert,"internal error"}}}}
```

Opening the [example page](https://hex.pm/api/packages/soap) in a browser works fine, so it's not an expired certificate or random other misfortune.

**Third edit**: [Current status](https://www.youtube.com/watch?v=AbSehcT19u0).
