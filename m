From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Mon, 19 Jun 2017 12:34:10 +0000
Message-ID: <26681.c309426215@nixpkgs.nixlore.dev>
In-Reply-To: <26681@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#issuecomment-309426215
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's very easy to lock users out of the website

Well, personally I do not think that HSTS is _that_ scary, it does not pin a certificate and obtaining a valid certificate nowadays is incredibly easy.

Anyway, I’m thinking about something like:

~~~~
virtualHosts."example.com" = {
  sslStrict = {
    enable = false;
    maxAge = 31536000;
    includeSubDomains = true;
  };
};
~~~~

I am also inclined towards always sending the header, but setting `max-age=0` if `enable` is `false`. That way changing `enable` to `false` will actually _disable_ HSTS, not just stop sending the header.
