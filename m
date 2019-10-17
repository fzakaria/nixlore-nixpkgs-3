From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 17 Oct 2019 21:39:47 +0000
Message-ID: <71221.c543372945@nixpkgs.nixlore.dev>
In-Reply-To: <71221@nixpkgs.nixlore.dev>
References: <71221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71221#issuecomment-543372945
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there's a distinct difference in the shebangs on darwin after the update

###### Before
```
#!/nix/store/gaascisqfmxckzhvs5q1wbx6ycsbk4fi-python3-3.7.4/bin/python3.7
```

##### After
```
#!/nix/store/p2jiplya6d80vnr7kpj3dmfn9d06qysm-python3-3.7.5-env/bin/python3
```

I overlooked that python.withPackages creates a wrapper and scripts are not allowed in shebangs.
That's why the package links into sys.path. Interesting that it's only an issue for darwin though.

I believe if I satiate 
* https://gitlab.gnome.org/GNOME/gtk-doc/blob/GTK_DOC_1_32/meson.build#L42 

in any other way the issue will be fixed :+1: 

(pr incoming once I test on darwin)
