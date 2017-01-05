From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache httpd NixOS module can no longer serve up content from the store
Date: Thu, 05 Jan 2017 21:39:40 +0000
Message-ID: <21684.c270765310@nixpkgs.nixlore.dev>
In-Reply-To: <21684@nixpkgs.nixlore.dev>
References: <21684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21684#issuecomment-270765310
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I guess it's [this stuff](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix#L712-L717) hiding the real bug then:

```nix
            ${optionalString (mainCfg.documentRoot != null)
            ''
              # Create the document root directory if does not exists yet
              mkdir -p ${mainCfg.documentRoot}
            ''
            }
```

Is that really necessary? How often do you want to point your server at a directory that doesn't exist and have the server create it? @svanderburg
