From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 19:06:28 +0000
Message-ID: <74091.c561793128@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561793128
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer any idea how to add mlflow from within the derivation?

```
  # TODO need to add mlflow here
  mlPython = python.withPackages(ps: with ps; [ gunicorn]);
  patchPhase = ''
    substituteInPlace mlflow/utils/process.py --replace \
      "child = subprocess.Popen(cmd, env=cmd_env, cwd=cwd, universal_newlines=True," \
      "cmd[0]='${mlPython.interpreter}'; cmd.insert(1, '$out/bin/gunicornMlflow'); child = subprocess.Popen(cmd, env=cmd_env, cwd=cwd, universal_newlines=True,"
  '';

  gunicornScript = writeText "gunicornMlflow"
    ''
      import re
      import sys
      from gunicorn.app.wsgiapp import run
      if __name__ == '__main__':
        sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', ''', sys.argv[0])
        sys.exit(run())
    '';
    
    postInstall = ''
      ln -s ${gunicornScript} $out/bin/gunicornMlflow
      wrapPythonProgramsIn $out/bin/gunicornMlflow
  '';
```
