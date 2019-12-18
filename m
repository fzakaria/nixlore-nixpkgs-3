From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Wed, 18 Dec 2019 05:30:48 +0000
Message-ID: <73113.r333736522@nixpkgs.nixlore.dev>
In-Reply-To: <73113@nixpkgs.nixlore.dev>
References: <73113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113#pullrequestreview-333736522
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I applied this to nixpkgs master, converted my configuration, and merged my http:// and https:// virtualhosts into a single virtualhost. That broke https:// because I had
```
        listen = [
          { ip = "1.2.3.4"; port = 80; }
          { ip = "1.2.3.4"; port = 443; }
        ];
```
which caused Apache to run HTTP without SSL on port 443.

From the implementation in nginx, I correctly guessed that I could do this here too:
```
        listen = [
          { ip = "1.2.3.4"; port = 80; }
          { ip = "1.2.3.4"; port = 443; ssl = true; }
        ];
```
<s>but this is perplexingly undocumented in apache-httpd/per-server-options.nix. (Yes, it really does work, but I cannot figure out why.)</s>
