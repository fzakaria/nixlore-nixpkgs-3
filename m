From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scikit-build: init at 0.8.1
Date: Wed, 30 Jan 2019 16:31:57 +0000
Message-ID: <54890.c459011665@nixpkgs.nixlore.dev>
In-Reply-To: <54890@nixpkgs.nixlore.dev>
References: <54890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54890#issuecomment-459011665
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the expression, but the tests now triggers a bug in the way python3 is build at the moment.

On an older NixOS system:
```
$ python3 -c 'import sysconfig; print(sysconfig.get_config_var("INCLUDEPY"))' 
/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/include/python3.6m
```

On the current unstable channel:
```
$ nix-shell --pure -p python36 --run "python3 -c 'import sysconfig; print(sysconfig.get_config_var(\"INCLUDEPY\"))'"
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.6.8/include/python3.6m
```
I will triage the source of the issue a bit longer, but it seems like ```nuke-references``` breaks ```sysconfig``` at the moment.
