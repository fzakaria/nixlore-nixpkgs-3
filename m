From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Wed, 15 Apr 2020 21:53:25 +0000
Message-ID: <85223.c614299115@nixpkgs.nixlore.dev>
In-Reply-To: <85223@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#issuecomment-614299115
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm test failed again, but I can't reproduce it locally. It actually fails for two reasons. 

```
 - Test "Can request wildcard certificates using DNS-01 challenge" failed with error: "command `curl --cacert /tmp/ca.crt https://c.example.com/ | grep -qF 'hello world'` failed (exit code 1)"
```

fails because of time-travelling.  however it is much more flakey on CI then it seems locally. I can't reproduce


```
client: must succeed: curl --cacert /tmp/ca.crt https://d.example.com/
client # curl: (60) SSL certificate problem: self signed certificate in certificate chain
client # More details here: https://curl.haxx.se/docs/sslcerts.html
client #
client # curl failed to verify the legitimacy of the server and therefore could not
client # establish a secure connection to it. To learn more about this situation and
client # how to fix it, please visit the web page mentioned above.
client: output:
error: command `curl --cacert /tmp/ca.crt https://d.example.com/` failed (exit code 60)
(15.79 seconds)
```
seems to be a legitimate issue; but I cant reproduce locally either
