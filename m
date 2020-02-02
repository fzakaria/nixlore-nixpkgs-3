From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS over TLS wiki setup not working
Date: Sun, 02 Feb 2020 23:13:41 +0000
Message-ID: <79102.c581188507@nixpkgs.nixlore.dev>
In-Reply-To: <79102@nixpkgs.nixlore.dev>
References: <79102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79102#issuecomment-581188507
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works now!
What I did to make it work: I used cloudflare as my DNS server for Stubby
```
        # The Cloudflare server
          - address_data: 1.1.1.1
            tls_port: 853
            tls_auth_name: "cloudflare-dns.com"
````
@vdot0x23 I forgot to say that when I had the problem, I wasn't able to access any page, which possibly suggested that `unicast.censurfridns.dk` could be inaccessible in some region. Should the wiki be updated to include something along the line of "if you can't access any website, try using cloudflare instead"?
