From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broot: 0.10.2 -> 0.11.8
Date: Fri, 10 Jan 2020 17:44:46 +0000
Message-ID: <77415.c573135646@nixpkgs.nixlore.dev>
In-Reply-To: <77415@nixpkgs.nixlore.dev>
References: <77415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77415#issuecomment-573135646
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend something like this:
```
  postPatch = ''
    substituteInPlace src/verb_store.rs --replace '"/bin/' '"${coreutils}/bin/'
  '';
```
