From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [RFC] Python library wrappers
Date: Fri, 11 Jan 2019 21:43:00 +0000
Message-ID: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some python libraries require specific environment variables to be set. One example are those that use gtk libraries. On most other distros, those environment variables would either be set in the global environment or the dependencies would be found in standard paths. Since that is not the case for nixos, we need to hardcode those environment variables into the libraries.

We have `makeWrapper` for binaries. Here I try (purely as a proof of concept, kept as simple as possible) to add a `makePythonWrapper` function that does the same for python libraries. In particular, this would make the gtk3 matplotlib backend usable without using `nix-shell` and without manually setting environment variables.

```
python3 -c 'import matplotlib.pyplot as p; p.switch_backend("gtk3agg")'
```

Should now succeed. This works because python always executes all parent modules before importing a module. So by adding some code to the top of the topmost module (taking care to leave module docstrings in tact), we can set environment variables as soon as a module is imported.

Some next steps/improvements would be:

- factor out `makePythonWrapper`
- provide the full functionality `makeWrapper` provides
- automatically determine the right `__init__.py` to modify
- provide a GTK setup hook or maybe adapt the existing one

What do you think?

CC @jtojnar @FRidh 

(This is *not* about enabling the gtk backend in matplotlib by default, that is just for easier testing)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53816
base-commit: 70013f236b3d8e50c57de2904f0ca70da6595034
