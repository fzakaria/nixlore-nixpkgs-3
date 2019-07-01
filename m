From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Mon, 01 Jul 2019 19:05:30 +0000
Message-ID: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here's an `strace` of `nvim` where the YouCompleteMe plugin (running python3 as the plugin host in `nvim`, presumably; see trace below) attempts to start the `ycmd` server (a python2 program):

```
215 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python27.zip", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                
216 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib", {st_mode=S_IFDIR|0555, st_size=134, ...}) = 0                                                                                                                                                                                                                                                       
217 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python27.zip", 0x7fffe1f0f430) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                
218 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                   
219 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib", {st_mode=S_IFDIR|0555, st_size=134, ...}) = 0                                                                                                                                                                                                                                                       
220 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7", 0x7fffe1f0f430) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                   
221 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/plat-linux2", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                       
222 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                   
223 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib", {st_mode=S_IFDIR|0555, st_size=134, ...}) = 0                                                                                                                                                                                                                                                       
224 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/plat-linux2", 0x7fffe1f0f430) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                       
225 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/lib-tk", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                            
226 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                   
227 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib", {st_mode=S_IFDIR|0555, st_size=134, ...}) = 0                                                                                                                                                                                                                                                       
228 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/lib-tk", 0x7fffe1f0f430) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                            
229 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/lib-old", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                           
230 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                   
231 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib", {st_mode=S_IFDIR|0555, st_size=134, ...}) = 0                                                                                                                                                                                                                                                       
232 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/lib-old", 0x7fffe1f0f430) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                           
233 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/lib-dynload", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                       
234 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7", 0x7fffe1f0c3b0) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                                   
235 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib", {st_mode=S_IFDIR|0555, st_size=134, ...}) = 0                                                                                                                                                                                                                                                       
236 stat("/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env/lib/python2.7/lib-dynload", 0x7fffe1f0f430) = -1 ENOENT (No such file or directory)                                                                                                                                                                                                                       
237 write(2, "ImportError", 11)             = 11                                                                                                                                                                                                                                                                                                                                  
238 write(2, ": ", 2)                       = 2                                                                                                                                                                                                                                                                                                                                   
239 write(2, "No module named site", 20)    = 20                                                                                                                                                                                                                                                                                                                                  
240 write(2, "\n", 1)                       = 1                                                                                                                                                                                                                                                                                                                                   
```

It would seem that the neovim package does something such that when a python3 neovim plugin starts a python2 program, the python2 program's idea of `PYTHONHOME` is set to the environment created for the remote plugin host.

This can be confirmed running this in `nvim`:

```
:py import os; print(os.environ['PYTHONHOME'])                                                                                                                                                                                                                                                                                                                                    
```

That will print the `/nix/store/xxwxhdpasj6mcv3mvxdd4n3hyp13izd0-python3-3.7.2-env` path from above.

### Steps to reproduce

```
$ strace -o process_dump -ff nvim
```

Note that the ycm plugin complains about the server shutting down. Look through the traces to see the aforementioned "ImportError: No module named site" message.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0-17-generic, Ubuntu, 19.04 (Disco Dingo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs"`
 - channels(cstrahan): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/cstrahan/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64048
