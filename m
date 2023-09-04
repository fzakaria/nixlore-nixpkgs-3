From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible: Module maven_artifact.py missing dependency
Date: Mon, 04 Sep 2023 12:59:52 +0000
Message-ID: <25869.c1705233411@nixpkgs.nixlore.dev>
In-Reply-To: <25869@nixpkgs.nixlore.dev>
References: <25869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25869#issuecomment-1705233411
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's annoying that ansible doesn't pick up the python in PATH but the unwrapped one. What I use as a quick hack:
```
      devShells.${system}.default =
        let
          pyEnv = pkgs.python3.withPackages (p: [
            # p.ansible
            p.ansible-core
            p.boto3
          ]);
        in

        pkgs.mkShell {
          name = "whyonearthwouldyouuseansiblewhennixexists";
          buildInputs = [
            pkgs.jq
            pkgs.nodejs
            pyEnv
          ];

          shellHook = ''
            # this is a hack because for some reason ansible doesn't pick the python in
            # path and thus doesn't find boto3
            cat <<EOF > ansible.cfg
            [defaults]
            interpreter_python=${pyEnv.interpreter}
            EOF
          '';
        };
```
Seems like one can set an environment variable too https://docs.ansible.com/ansible/latest/reference_appendices/config.html#envvar-ANSIBLE_PYTHON_INTERPRETER .

Note that if you set the interpreter in a playbook, it's not `interpreter_python` but `ansible_python_interpreter` (just why ? so you could sell consultancy services xD ?)
