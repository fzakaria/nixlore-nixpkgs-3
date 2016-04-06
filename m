From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroku toolbelt is broken (in an unrecoverable manner) after deleting your ~/.heroku directory
Date: Wed, 06 Apr 2016 12:43:53 +0000
Message-ID: <14496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14496
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Deleting your `~/.heroku` directory appears to cause unrecoverable problems. This follows the merge of https://github.com/NixOS/nixpkgs/pull/13914.
### Steps to reproduce

```
$ mv ~/.heroku ~/.heroku-backup

$ nix-shell -p heroku

[nix-shell:~/projects/development/myproject]$ heroku
Installing Heroku Toolbelt v4... done.
For more information on Toolbelt v4: https://github.com/heroku/heroku-cli
heroku-cli: Adding dependencies... 6.68 MB/6.68 MB
heroku-cli: Adding dependencies... 6.68 MB/6.68 MB
 ▸    rename /home/myusername/.heroku/tmp/732830271/file /nix/store/rykiflhsfl9sa96mhrsiqh5dil5w9947-nodejs-5.9.0/bin/node: invalid cross-device link
heroku-cli: Adding dependencies... 6.68 MB/6.68 MB
heroku-cli: Adding dependencies... 6.68 MB/6.68 MB
 ▸    rename /home/myusername/.heroku/tmp/867538066/file /nix/store/rykiflhsfl9sa96mhrsiqh5dil5w9947-nodejs-5.9.0/bin/node: invalid cross-device link
heroku-cli: Installing core plugins...
 ▸    module.js:341
 ▸        throw err;
 ▸        ^
 ▸    
 ▸    Error: Cannot find module '/home/myusername/.heroku/npm-3.8.5/cli.js'
 ▸        at Function.Module._resolveFilename (module.js:339:15)
 ▸        at Function.Module._load (module.js:290:25)
 ▸        at Function.Module.runMain (module.js:447:10)
 ▸        at startup (node.js:142:18)
 ▸        at node.js:939:3
module.js:341
    throw err;
    ^

Error: Cannot find module '/home/myusername/.heroku/npm-3.8.5/cli.js'
    at Function.Module._resolveFilename (module.js:339:15)
    at Function.Module._load (module.js:290:25)
    at Function.Module.runMain (module.js:447:10)
    at startup (node.js:142:18)
    at node.js:939:3

 ▸    exit status 1
heroku-cli: Installing core plugins (retrying)...
 ▸    Error installing package. 
 ▸    module.js:341
 ▸        throw err;
 ▸        ^
 ▸    
 ▸    Error: Cannot find module '/home/myusername/.heroku/npm-3.8.5/cli.js'
 ▸        at Function.Module._resolveFilename (module.js:339:15)
 ▸        at Function.Module._load (module.js:290:25)
 ▸        at Function.Module.runMain (module.js:447:10)
 ▸        at startup (node.js:142:18)
 ▸        at node.js:939:3
 ▸    
 ▸    Try running again with GODE_DEBUG=info to see more output.
heroku-cli: Adding dependencies... 6.68 MB/6.68 MB
heroku-cli: Adding dependencies... 6.68 MB/6.68 MB
 ▸    rename /home/myusername/.heroku/tmp/705578544/file /nix/store/rykiflhsfl9sa96mhrsiqh5dil5w9947-nodejs-5.9.0/bin/node: invalid cross-device link
heroku-cli: Installing core plugins...
 ▸    module.js:341
 ▸        throw err;
 ▸        ^
 ▸    
 ▸    Error: Cannot find module '/home/myusername/.heroku/npm-3.8.5/cli.js'
 ▸        at Function.Module._resolveFilename (module.js:339:15)
 ▸        at Function.Module._load (module.js:290:25)
 ▸        at Function.Module.runMain (module.js:447:10)
 ▸        at startup (node.js:142:18)
 ▸        at node.js:939:3
module.js:341
    throw err;
    ^

Error: Cannot find module '/home/myusername/.heroku/npm-3.8.5/cli.js'
    at Function.Module._resolveFilename (module.js:339:15)
    at Function.Module._load (module.js:290:25)
    at Function.Module.runMain (module.js:447:10)
    at startup (node.js:142:18)
    at node.js:939:3

 ▸    exit status 1
heroku-cli: Installing core plugins (retrying)...
 ▸    Error installing package. 
 ▸    module.js:341
 ▸        throw err;
 ▸        ^
 ▸    
 ▸    Error: Cannot find module '/home/myusername/.heroku/npm-3.8.5/cli.js'
 ▸        at Function.Module._resolveFilename (module.js:339:15)
 ▸        at Function.Module._load (module.js:290:25)
 ▸        at Function.Module.runMain (module.js:447:10)
 ▸        at startup (node.js:142:18)
 ▸        at node.js:939:3
 ▸    
 ▸    Try running again with GODE_DEBUG=info to see more output.
 !    error getting commands pid 5442 exit 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14496
