From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: accept conf override as attrset and str
Date: Sun, 01 Mar 2020 19:16:58 +0000
Message-ID: <81452.c593133936@nixpkgs.nixlore.dev>
In-Reply-To: <81452@nixpkgs.nixlore.dev>
References: <81452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81452#issuecomment-593133936
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with an attrset I fail to overwrite the keys in `default_server_config` while merging:

This `nix` config
```nix
               default_server_config = {
                  m.homeserver = {
                    base_url = "https://example.org";
                    server_name = "example.org";
                  };
                  m.identity_server = {
                    base_url = "";
                  };
                };
```

becomes (json)

```json
 "default_server_config": {
    "m.homeserver": {
      "base_url": "https://matrix-client.matrix.org",
      "server_name": "matrix.org"
    },
    "m.identity_server": {
      "base_url": "https://vector.im"
    },
    "m": {
      "homeserver": {
        "base_url": "https://example.org",
        "server_name": "example.org"
      },
      "identity_server": {
        "base_url": ""
      }
    }
  },
```
