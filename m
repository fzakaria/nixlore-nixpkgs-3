From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: Fix "libocsync.so.0 not found" error
Date: Tue, 24 May 2016 18:49:26 +0000
Message-ID: <15406.c221367060@nixpkgs.nixlore.dev>
In-Reply-To: <15406@nixpkgs.nixlore.dev>
References: <15406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15406#issuecomment-221367060
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further testing with the configurePhase included and with it absent, and the problem seems to be that for some reason whatsoever lib64 (which is just a link to lib) isn't created when leaving the configurePhase empty. 

Also the only additional configuration needed in the configurePhase is
              `
                configurePhase = ''
        cmake -DCMAKE_INSTALL_PREFIX=$out \
        .
        ''; 
`

Still normally this shouldn't be the cause because this is exactly what the cmake hook does.

Edit: Edit: Yes it makes a difference because the cmake hook does a little bit more than the defined phase above. mybad
