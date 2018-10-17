From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Wed, 17 Oct 2018 05:58:48 +0000
Message-ID: <48270.c430499759@nixpkgs.nixlore.dev>
In-Reply-To: <48270@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#issuecomment-430499759
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your good review! I have changed the package so that it should now be okay:
- fixed typos
- removed `python3` and use only python36Packages now
- removed pythonEnv and added necessary libraries to pythonPath.
Thank you very much for pointing this out. I initially only used buildInputs which didn't work and found propagatedBuildInputs being used in another package. Both work but pythonPath is obviously the proper variable to use
- remove unnecessary `name` variable
