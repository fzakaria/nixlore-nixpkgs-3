From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Mon, 25 Nov 2019 08:45:54 +0000
Message-ID: <73570.c558051533@nixpkgs.nixlore.dev>
In-Reply-To: <73570@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#issuecomment-558051533
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk Thanks! Yes interested in hacking on this some more, so feel free to add me to  maintainers.

That shell works pretty nicely for my purposes - will experiment some more with it. Only issue I ran into is that the symlink won't apply properly if the `node_modules/bs-platform` link already exists so found I needed `-n` to handle that:
```
ln -sfn ${bs-platform} ./node_modules/bs-platform
```
For interop with npm scripts (i.e. `npm run bsb`) you'd need a second symlink like:
```
ln -sfn ${bs-platform}/bin/* ./node_modules/.bin
```
