From: "AdrianVovk" <AdrianVovk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: useACMEHost does not add subdomain as valid to SSL certificate
Date: Wed, 16 May 2018 13:44:08 +0000
Message-ID: <40593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40593
X-GitHub-Login: AdrianVovk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm setting up a webserver with (roughly) this kind of structure:
```
"carbon.sh" {
   useACME = true;
   serverAliases = [ "www.carbon.sh" ];
   [...]
}
"source.carbon.sh" {
   useACMEHost = "carbon.sh";
   [...]
}
```

When using this config, `source.carbon.sh` does not get added to the list of domains on my SSL certificate. Only `www.carbon.sh` and `carbon.sh` work. If I add the broken subdomain as an alias of carbon.sh, it works, but the functionality is broken.

I'm guessing the issue happens because of [the conditions on this line](https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/services/web-servers/nginx/default.nix#L595). For some reason if a domain uses `useACMEHost`, it gets excluded from the list of approved domains on the certificate.

### Steps to reproduce
Follow the same configuration I wrote out on my issue description. Or you can try and access my site. carbon.sh will work but source.carbon.sh will say this:
> This server could not prove that it is source.carbon.sh; its security certificate is from carbon.sh. This may be caused by a misconfiguration or an attacker intercepting your connection.

## Technical details
~Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the results.~

I currently do not have access to my server, so I cannot run this command. I could post it in a little while once I get to my machine and log in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40593
