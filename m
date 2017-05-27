From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: wrap the executable
Date: Sat, 27 May 2017 11:19:33 +0000
Message-ID: <26151.c304445877@nixpkgs.nixlore.dev>
In-Reply-To: <26151@nixpkgs.nixlore.dev>
References: <26151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26151#issuecomment-304445877
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. This is what I did (results without this fix):

```
$ nix-shell -p nbstripout -p which --pure
```

Now, `python` and `jupyter` have been added to `PATH`:
```
$ which python
/nix/store/83xv5vjqs8qxzdsqs8dmni23wfkbx43a-python-2.7.13/bin/python
$ which jupyter
/nix/store/78iqhpa3k46ywjc5b9vm2gm5paarpf9p-python2.7-jupyter_core-4.3.0/bin/jupyter
```

Also, the Python dependencies are in `PYTHONPATH`:
```
$ python -c "import nbformat"; echo $?
0
```
