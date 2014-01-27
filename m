From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bully, a wpa/wpa2 passphrase retriever from wps enabled devices
Date: Mon, 27 Jan 2014 08:27:53 +0000
Message-ID: <1604.c33348869@nixpkgs.nixlore.dev>
In-Reply-To: <1604@nixpkgs.nixlore.dev>
References: <1604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1604#issuecomment-33348869
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add to the let vs rec version some more:

```
find nixpkgs -name "default.nix" -exec grep -lPzo "(?s).*let.*version.*in.*" {} \; | wc -l      
541
```

vs

```
find nixpkgs -name "default.nix" -exec grep -lPzo "(?s).*rec.*name.*version.*" {} \; | wc -l
803
```

So, according to this naive estimate, rec version seems more favored for simple scripts and I agree it looks nicer. I'm still curious whether rec incurs some penalty? I'm thinking rec needs to pass over the closure one more time than let?
