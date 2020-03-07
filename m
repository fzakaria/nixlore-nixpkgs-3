From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sat, 07 Mar 2020 22:25:30 +0000
Message-ID: <80907.c596143602@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-596143602
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil My idea was that the `init-version` file handling would be done entirely at activation time, which would happen on the deployed machine in the case of nixops. If the file is missing the script writes the value of `stateVersion` to it. If it exists, the script reads the file content and checks it against the current value of `stateVersion` and errors out if they differ. If the configuration contains `i.really.know.what.stateVersion.does = true` then this check would be omitted from the activation script.

Note, this is just a half baked idea that I have no plan of implementing anywhere but have as a backup plan in case I start getting inundated with complaints related to `stateVersion`. It is my "nuke it from orbit" plan 🙂
