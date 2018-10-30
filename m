From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 30 Oct 2018 14:46:03 +0000
Message-ID: <20649.c434329970@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-434329970
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 I don’t believe that precompilation can always be done, and sometimes needs to be changed based on the code being generated. See this issue for example 
https://github.com/JuliaLang/Distributed.jl/issues/53 that uses remote references that could change between sessions

Edit: moreover precompilation does not appear to be deterministic, further complicating the DEPOT-PATH approach 
https://github.com/JuliaLang/julia/issues/25900
