From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo.
Date: Thu, 26 Dec 2019 20:10:00 +0000
Message-ID: <76526.c569125958@nixpkgs.nixlore.dev>
In-Reply-To: <76526@nixpkgs.nixlore.dev>
References: <76526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569125958
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem lies in the library vscode uses for the prompt.
https://github.com/jorangreef/sudo-prompt/blob/3bfa62163b59e45111436c695ee8e7e2befbe310/index.js#L202, is a hardcoded FHS path. We need to patch the paths somehow.
