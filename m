From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak3 selectors missing
Date: Tue, 20 Sep 2016 07:52:03 +0000
Message-ID: <18772.c248229887@nixpkgs.nixlore.dev>
In-Reply-To: <18772@nixpkgs.nixlore.dev>
References: <18772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18772#issuecomment-248229887
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selector is package's name, which is `teamspeak-client`.

`teamspeak_client` is attribute path. If you want to pass tha, to nix-env, add `-A` option:

```
nix-env -f . -uA teamspeak_client
```

I see teamspeak is present in the master:

```
rasen@ashmalko ~/nixpkgs> nix-env -f . -qaP --description '*' | grep teamspeak
teamspeak_client                                          teamspeak-client-3.0.19.4                                                     The TeamSpeak voice communication tool
teamspeak_server                                          teamspeak-server-3.0.12.4                                                     TeamSpeak voice communication server
```
