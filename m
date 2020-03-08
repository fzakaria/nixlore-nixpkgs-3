From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs-vault: 2.12.0c -> 2.12.0e
Date: Sun, 08 Mar 2020 15:39:13 +0000
Message-ID: <81670.c596218687@nixpkgs.nixlore.dev>
In-Reply-To: <81670@nixpkgs.nixlore.dev>
References: <81670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81670#issuecomment-596218687
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is broken… bitwarden_rs doesn't start with this. Before the path looked like this 
```
ls /nix/store/zqkdqirhw6zyyyfkw91zg3pza70j6yhg-bitwarden_rs-vault-2.12.0c/share/bitwarden_rs/vault

app/         browserconfig.xml  duo-connector.html  fonts/   index.html  manifest.json  u2f-connector.html
app-id.json  connectors/        favicon.ico         images/  locales/    scripts/       version.json      
```
After this, it's in a subfolder 
```
ls /nix/store/nz016987lzm7amps9wchcwnydlnd90qz-bitwarden_rs-vault-2.12.0e/share/bitwarden_rs/vault

web-vault/
```

I'll open a PR to fix this.
