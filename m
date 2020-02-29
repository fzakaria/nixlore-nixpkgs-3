From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymetno: init at 0.5.0
Date: Sat, 29 Feb 2020 18:16:39 +0000
Message-ID: <78132.c592976181@nixpkgs.nixlore.dev>
In-Reply-To: <78132@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132#issuecomment-592976181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pythonImportsCheckPhase () {
    echo "Executing pythonImportsCheckPhase"

    if [ -n "$pythonImportsCheck" ]; then
        echo "Check whether the following modules can be imported: $pythonImportsCheck"
        ( cd $out && eval "@pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ[\"pythonImportsCheck\"].split()))'" )
    fi
}
```
It will essentially do `python -c 'import XXXX'` to each of the modules you list. This will at least cause the python interpreter to import/evaluate all the modules that it needs at the beginning of the files.
