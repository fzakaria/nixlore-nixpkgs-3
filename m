From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about lua ecosystem progress
Date: Fri, 14 Jun 2019 05:42:27 +0000
Message-ID: <56398.c501975684@nixpkgs.nixlore.dev>
In-Reply-To: <56398@nixpkgs.nixlore.dev>
References: <56398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56398#issuecomment-501975684
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some nice things that would require upstream luarocks changes (from a brief preliminary investigation):
- [ ] Make `luarocks doc` work for luarocks derivations in the current profile
- [ ] Make `luarocks show` work for luarocks derivations in the current profile
- [ ] Make `luarocks list` work for luarocks derivations in the current profile
- [ ] Make the `luarocks.loader` module and the `luarocks which` command work for luarocks derivations in the current profile?

None of these are super necessary, but all would be potentially useful.

These would require changes to luarocks to make it capable of searching multiple rocks trees for the relevant operations. It already does this for `luarocks make`/`luarocks install` if you use `--deps-mode=all` (and explicitly specify the locations of the rocks trees), but it does not do this for other operations AFAICT.

They would also need changes to add a way to have `luarocks` *find* these rocks trees to begin with.
