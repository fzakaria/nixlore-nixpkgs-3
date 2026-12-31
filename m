From: "hyblocker" <hyblocker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: parsec-bin Failing due to constant 429s
Date: Thu, 31 Dec 2026 00:38:07 +0000
Message-ID: <609618.c8239536155@nixpkgs.nixlore.dev>
In-Reply-To: <609618@nixpkgs.nixlore.dev>
References: <609618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609618#issuecomment-8239536155
X-GitHub-Login: hyblocker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking a bit further into it:
```html
$ curl -v https://web.archive.org/web/20250226223019/https://builds.parsec.app/package/parsec-linux.deb
* Host web.archive.org:443 was resolved.
...
<!doctype html>
<html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>429 Too Many Requests</title></head>
<body style="font-family: sans-serif; max-width: 40em; margin: 2em auto; padding: 0 1em; line-height: 1.5">
<h1>Too many requests</h1>
<p>Your request is being blocked because our system has flagged it as suspected abusive bot traffic that is degrading the performance of the Wayback Machine.</p>
<p>We recognize this might be a false positive designation, that you might be a normal human and browser just trying to use our service. We apologize if that is the case.</p>
<p>Please know we are actively working to provide better service to humans and block high-volume robotic traffic that is overloading our systems. We wish that was an easier task.</p>
<p id="rl-email" data-why="N3">Please email info@archive.org with your OS/Browser and external IP address and the code N3 if you would like us to look into this further.</p>
<div id="rl-ref" hidden>
<p>If you would like us to look into this further, please email info@archive.org with your OS/Browser and this reference:</p>
<p><code id="rl-ref-line" style="overflow-wrap: anywhere"></code></p>
</div>
```
I seem to be able to access the URL fine from my web browser. I believe this bot detection may cause issues with other packages if they also rely on archive.org.
