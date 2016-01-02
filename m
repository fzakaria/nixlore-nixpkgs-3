From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.bash.enableCompletion = true; causes have: command not found on bash prompt
Date: Sat, 02 Jan 2016 16:43:15 +0000
Message-ID: <12080.c168405641@nixpkgs.nixlore.dev>
In-Reply-To: <12080@nixpkgs.nixlore.dev>
References: <12080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12080#issuecomment-168405641
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman: I had the same problem. A few packages in nixpkgs still uses deprecated "have" command. You can find them either with the command @jgillich showed, or `grep -rl "\<have\>" /nix/store/*/etc/bash_completion.d`. Please submit an issue per package you find that use 'have' (beware of false positives in the grep output).
