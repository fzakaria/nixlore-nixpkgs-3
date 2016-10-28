From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Fri, 28 Oct 2016 13:01:53 +0000
Message-ID: <19582.c256914402@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256914402
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize that my last two responses are sort of contradictory by the way. In the first one I was basically advocating Nix AST manipulation and in the second, I suggested not doing that. I think in my first reply, I was mostly reacting to NixON, and if it's going to be isomorphic to JSON, I'd probably just stick with JSON. I do think it can be nice to have an explicit "data model" for external sources we know how to update, especially if we can attach a notion of things to do when they change. For example, I'd love to be able to annotate a hack/workaround as being obviated by an upcoming release: "this patch/hack in the package expression goes away after 1.7.5" is currently expressed in human comments (if we're lucky). As another example, the data model can have nice ramifications for paranoid people wanting to check what sources their builds pull. Compare https://nixos.org/wiki/Download_all_sources, where we can predownload all the sources, but we can't easily track down where we got them from (which in many ways is more interesting from a reviewer's perspective). Your stuff could help with that, if done right.

If your system could systematize that (or at least have a consistent vision for how it would systematize it, even if it's not implemented at first), it would make me incredibly happy. So I do see the value in coming up with an explicit data model for what it means to pull something in from the outside.
