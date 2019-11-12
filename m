From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature] Implement programs.fish.enableCompletion
Date: Tue, 12 Nov 2019 12:29:55 +0000
Message-ID: <73264.c552873285@nixpkgs.nixlore.dev>
In-Reply-To: <73264@nixpkgs.nixlore.dev>
References: <73264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73264#issuecomment-552873285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can take the generated completions (run the `fish_update_completions` and look into `~/.local/share/fish/generated_completions`) and add the attributes manually. It should not be that hard, something like this https://github.com/fish-shell/fish-shell/blob/ac2eed2ffa71aa6db08dad2ea6f6b0dd89f815d6/share/completions/composer.fish#L223, only replacing the function with one that returns list of attributes. Try looking at bash completion how they do it.
