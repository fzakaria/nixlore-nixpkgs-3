From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Sat, 25 Apr 2020 01:41:50 +0000
Message-ID: <73810.c619300077@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-619300077
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pedrovelho you shouldn't run `bash ./Microsoft.Python.LanguageServer`, this is a binary file and not a Bash script. Maybe you can poke around in `~/.vscode/extensions/ms-python.python-2020.4.74986/languageServer.0.5.45/` and check that the file you're trying to run has the executable bit set and isn't a broken symlink or something? If it ends up being a linker problem it might be relevant to this thread, otherwise I think it's something else.
