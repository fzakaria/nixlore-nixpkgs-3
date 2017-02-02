From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook service
Date: Thu, 02 Feb 2017 11:22:39 +0000
Message-ID: <10713.c276932074@nixpkgs.nixlore.dev>
In-Reply-To: <10713@nixpkgs.nixlore.dev>
References: <10713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10713#issuecomment-276932074
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh - there isn't much to it, it's basically, stylized:

```
  deps = with pkgs.python2Packages; [ notebook sqlalchemy_1_0 matplotlib pandas psycopg2 scikitlearn flask jupyter_core ];
  proppynb = pkgs.python.buildEnv.override {
    extraLibs = deps;
    ignoreCollisions = true;
  };

[...]
    systemd.services.proppy-notebooks = {
      description = "notebook instance";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];

      serviceConfig = {
        User = config.users.extraUsers.proppy-notebooks.name;
        WorkingDirectory = "~";
        ExecStart = "${proppynb}/bin/ipython notebook --port=${toString port} --NotebookApp.base_url=/notebooks/ --debug";
      };
    };
```
