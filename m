From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Mon, 06 Apr 2020 10:24:33 +0000
Message-ID: <84409.c609709267@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-609709267
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae I'm not sure if I understood the issue correctly, but you should refer to certificates from `/var/lib/acme/${name}/*.pem`, not `/var/lib/acme/.lego/certificates/…`.

```nix
security.acme.certs.web = {
  domain = "example.com";
}
security.acme.certs.xmpp = {
  domain = "example.com";
  extraDomains = "uploads.example.com";
};
```

This should create two timers writing to `/var/lib/acme/web/*.pem` and `/var/lib/acme/xmpp/*.pem`, right?
