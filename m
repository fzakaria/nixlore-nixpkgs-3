From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 20:55:03 +0000
Message-ID: <606093.c7967337911@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093#issuecomment-7967337911
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222205503.P7FyqdRqJp4U0nGH1hfDlhon9ftqz1adcjILntiKuxo@z>

I don't see how grimmory is usable as a standalone CLI, it starts a web service and really would need to be used through something like our nixos module.

They don't need to be in buildInputs to be in the closure if we're using the wrapper. Only if the service actually needs the libraries, which is doubtful given you're trying to add them to the PATH, would they need to be in buildInputs.
