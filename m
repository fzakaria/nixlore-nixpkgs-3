From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Sat, 24 Oct 2015 15:00:16 +0000
Message-ID: <10551.c150824413@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-150824413
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: I don't really want to remove YAML and JSON, because that is the native Jenkins Job Builder interface. If we keep its native interface, JJB documentation and files with existing jobs can be imported right into NixOS. I think that is valuable.

If you don't like using `jsonJobs = builtins.toJSON <nix code>`, how about we add a `nixJobs` option alongside the existing ones?

Btw, I don't think using Nix instead of JSON will fix the merging issue; we have to use a "list of something" anyways to fix that. (I.e. how would Nix merge `{ job = { aaa }` and `{ job = { bbb }`?)
