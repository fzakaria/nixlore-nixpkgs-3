From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't create new project with Stack
Date: Sun, 26 Aug 2018 15:22:17 +0000
Message-ID: <45652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45652
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that it isn't possible to create a new project using `stack` when you're using the version from the stable channel (version 1.6.5 in 18.03). When I'm trying to create a new simple project I get the error messages. Creating a project with Stack from unstable (version 1.7.1) works perfectly.

I get the following error message:

```
Downloading template "simple" to create project "src" in src/ ...

The following parameters were needed by the template but not provided: author-email, author-name, category, copyright, github-username
You can provide them in /home/user/.stack/config.yaml, like this:
templates:
  params:
    author-email: value
    author-name: value
    category: value
    copyright: value
    github-username: value
Or you can pass each one as parameters like this:
stack new src simple -p "author-email:value" -p "author-name:value" -p "category:value" -p "copyright:value" -p "github-username:value"

Looking for .cabal or package.yaml files to use to init the project.
Using cabal packages:
- src/

Selecting the best among 14 snapshots...

Downloaded lts-12.7 build plan.    
Selected mirror https://s3.amazonaws.com/hackage.fpcomplete.com/                                 
Downloading root                                                                                 
Selected mirror https://s3.amazonaws.com/hackage.fpcomplete.com/                                 
Downloading timestamp                                                                            
Downloading snapshot                                                                             
Downloading mirrors                                                                              
Cannot update index (no local copy)                                                              
Downloading index                                                                                
Updated package index downloaded                                                                 
Update complete                                                                                  
Populated index cache.    
Unable to load cabal files for snapshot

----
Deleting cached snapshot file: /home/user/.stack/build-plan/lts-12.7.yaml
Recommendation: try running again. If this fails again, open an upstream issue at:
https://github.com/fpco/lts-haskell/issues/new
----
```

I remove the create directory (`src`) and remove `~/.stack/`, but got the following error message:

```
Downloading template "simple" to create project "src" in src/ ...

The following parameters were needed by the template but not provided: author-email, author-name, category, copyright, github-username
You can provide them in /home/user/.stack/config.yaml, like this:
templates:
  params:
    author-email: value
    author-name: value
    category: value
    copyright: value
    github-username: value
Or you can pass each one as parameters like this:
stack new src simple -p "author-email:value" -p "author-name:value" -p "category:value" -p "copyright:value" -p "github-username:value"

Looking for .cabal or package.yaml files to use to init the project.
Using cabal packages:
- src/

Selecting the best among 14 snapshots...

Downloaded lts-12.7 build plan.    
Selected mirror https://s3.amazonaws.com/hackage.fpcomplete.com/                                 
Downloading root                                                                                 
Selected mirror https://s3.amazonaws.com/hackage.fpcomplete.com/                                 
Downloading timestamp                                                                            
Downloading snapshot                                                                             
Downloading mirrors                                                                              
Cannot update index (no local copy)                                                              
Downloading index                                                                                
Updated package index downloaded                                                                 
Update complete                                                                                  
Populated index cache.    
Unable to load cabal files for snapshot

----
Deleting cached snapshot file: /home/user/.stack/build-plan/lts-12.7.yaml
Recommendation: try running again. If this fails again, open an upstream issue at:
https://github.com/fpco/lts-haskell/issues/new
----

Unable to parse cabal file for bhoogle-0.1.3.5@sha256:a3393794b22faabeb564c57f4a9506390b6b97b9792c6b4e130f15bf116099fd,1806: NoParse "license" 7
```

### Steps to reproduce

Remove any current directory with the same name as the project directory you want to create. Also remove `~/.stack/`. Try to create a new stack project with `stack new project simple`. 

## Technical details

`realpath $(which stack)`: `/nix/store/20fa3ff1y2islcvp4dc1la48lkprbz4s-stack-1.6.5/bin/stack`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45652
