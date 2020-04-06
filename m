From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Mon, 06 Apr 2020 10:27:48 +0000
Message-ID: <84409.c609710758@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-609710758
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your example @flokli I have trouble explaining it correctly :)

It will create two timers yes, but the content of /var/lib/acme/.lego/certificates will contain only one "set of file", `example.com.*`, which may or may not include `uploads.example.com` depending on the timer that ran first.

And this result will then be copied to both `/var/lib/acme/web/*.pem` and `/var/lib/acme/xmpp/*.pem` , so xmpp may have uploads.example.com missing if acme-web.timers was the first one to run.

Is it clearer presented like this?
