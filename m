From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New jupyter service
Date: Wed, 27 Feb 2019 21:29:39 +0000
Message-ID: <45697.c468038302@nixpkgs.nixlore.dev>
In-Reply-To: <45697@nixpkgs.nixlore.dev>
References: <45697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45697#issuecomment-468038302
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to chime in with my experience:

- the `logo32x32` and `logo64x64` docs are incorrect, I couldn't get them to work after trying to point to the right place and just commented them out for now. For the record, they should point [here](https://github.com/ipython/ipykernel/tree/master/ipykernel/resources) but when I try to do so it says that `logo32x32 should either be null or path` or something like that.
- if running Jupyter behind Nginx, you need to enable `proxyWebsockets`, for example:
    ```nix
    "example.com".locations."/" = {
        proxyPass = "http://111.222.333.444:9999";
        proxyWebsockets = true;
    }
    ```
    You should probably also enable all the `services.nginx.recommended*` options.
- `argv` should be: `[ "${env.interpreter}" "-m" "ipykernel_launcher" "-f" "{connection_file}" ]`, optionally broken up into a list of multiple strings. The last argument `{connection_file}` seems to be a special flag passed to ipykernel_launcher

Some details on what's necessary in the kernel spec: https://github.com/NixOS/nixpkgs/issues/10713#issuecomment-276938947
