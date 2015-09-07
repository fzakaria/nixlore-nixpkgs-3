From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-repl fails to build
Date: Mon, 07 Sep 2015 22:10:08 +0000
Message-ID: <9710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9710
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a fairly current copy of this repository, updating gives this error:
```
nix-repl.cc: In member function 'void NixRepl::mainLoop(const Strings&)':
nix-repl.cc:90:37: error: expected primary-expression before ',' token
     foreach (Strings::const_iterator, i, files)
                                     ^
nix-repl.cc:90:39: error: 'i' was not declared in this scope
     foreach (Strings::const_iterator, i, files)
                                       ^
nix-repl.cc:90:47: error: 'foreach' was not declared in this scope
     foreach (Strings::const_iterator, i, files)
                                               ^
nix-repl.cc: In member function 'void NixRepl::completePrefix(std::string)':
nix-repl.cc:213:40: error: expected primary-expression before ',' token
             foreach (Bindings::iterator, i, *v.attrs) {
                                        ^
nix-repl.cc:213:42: error: 'i' was not declared in this scope
             foreach (Bindings::iterator, i, *v.attrs) {
                                          ^
nix-repl.cc:213:53: error: 'foreach' was not declared in this scope
             foreach (Bindings::iterator, i, *v.attrs) {
                                                     ^
nix-repl.cc: In function 'bool isVarName(const string&)':
nix-repl.cc:254:36: error: expected primary-expression before ',' token
     foreach (string::const_iterator, i, s)
                                    ^
nix-repl.cc:254:38: error: 'i' was not declared in this scope
     foreach (string::const_iterator, i, s)
                                      ^
nix-repl.cc:254:42: error: 'foreach' was not declared in this scope
     foreach (string::const_iterator, i, s)
                                          ^
  0  106M    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0nix-repl.cc: In member function 'bool NixRepl::processLine(std::string)':
nix-repl.cc:332:53: error: expected primary-expression before ',' token
                 foreach (DerivationOutputs::iterator, i, drv.outputs)
                                                     ^
nix-repl.cc:332:55: error: 'i' was not declared in this scope
                 foreach (DerivationOutputs::iterator, i, drv.outputs)
                                                       ^
nix-repl.cc:332:69: error: 'foreach' was not declared in this scope
                 foreach (DerivationOutputs::iterator, i, drv.outputs)
                                                                     ^
nix-repl.cc: In member function 'void NixRepl::initEnv()':
nix-repl.cc:396:39: error: expected primary-expression before ',' token
     foreach (StaticEnv::Vars::iterator, i, state.staticBaseEnv.vars)
                                       ^
nix-repl.cc:396:41: error: 'i' was not declared in this scope
     foreach (StaticEnv::Vars::iterator, i, state.staticBaseEnv.vars)
                                         ^
nix-repl.cc:396:68: error: 'foreach' was not declared in this scope
     foreach (StaticEnv::Vars::iterator, i, state.staticBaseEnv.vars)
                                                                    ^
nix-repl.cc: In member function 'void NixRepl::reloadFiles()':
nix-repl.cc:408:31: error: expected primary-expression before ',' token
     foreach (Strings::iterator, i, old) {
                               ^
nix-repl.cc:408:33: error: 'i' was not declared in this scope
     foreach (Strings::iterator, i, old) {
                                 ^
nix-repl.cc:408:39: error: 'foreach' was not declared in this scope
     foreach (Strings::iterator, i, old) {
                                       ^
nix-repl.cc: In member function 'void NixRepl::addAttrsToScope(nix::Value&)':
nix-repl.cc:419:32: error: expected primary-expression before ',' token
     foreach (Bindings::iterator, i, *attrs.attrs)
                                ^
nix-repl.cc:419:34: error: 'i' was not declared in this scope
     foreach (Bindings::iterator, i, *attrs.attrs)
                                  ^
nix-repl.cc:419:49: error: 'foreach' was not declared in this scope
     foreach (Bindings::iterator, i, *attrs.attrs)
                                                 ^
nix-repl.cc: In member function 'std::ostream& NixRepl::printValue(std::ostream&, nix::Value&, unsigned int, NixRepl::ValuesSeen&)':
nix-repl.cc:512:40: error: expected primary-expression before ',' token
             foreach (Bindings::iterator, i, *v.attrs)
                                        ^
nix-repl.cc:512:42: error: 'i' was not declared in this scope
             foreach (Bindings::iterator, i, *v.attrs)
                                          ^
nix-repl.cc:512:53: error: 'foreach' was not declared in this scope
             foreach (Bindings::iterator, i, *v.attrs)
                                                     ^
nix-repl.cc:525:60: error: 'struct nix::Value' has no member named 'list'
                     for (unsigned int j = 0; j < i->value->list.length; ++j)
                                                            ^
nix-repl.cc:526:73: error: 'struct nix::Value' has no member named 'list'
                         hidden.insert(state.forceStringNoCtx(*i->value->list.elems[j]));
                                                                         ^
nix-repl.cc:530:38: error: expected primary-expression before ',' token
             foreach (Sorted::iterator, i, sorted) {
                                      ^
nix-repl.cc:552:10: error: 'tList' was not declared in this scope
     case tList:
          ^
nix-repl.cc:557:44: error: 'struct nix::Value' has no member named 'list'
             for (unsigned int n = 0; n < v.list.length; ++n) {
                                            ^
nix-repl.cc:558:33: error: 'struct nix::Value' has no member named 'list'
                 if (seen.find(v.list.elems[n]) != seen.end())
                                 ^
nix-repl.cc:562:44: error: 'struct nix::Value' has no member named 'list'
                         printValue(str, *v.list.elems[n], maxDepth - 1, seen);
                                            ^
builder for ‘/nix/store/g6g4gzqsln1scrg4jvi3giqmcjpc9hfq-nix-repl-1.10-57aeef0.drv’ failed with exit code 1
killing process 29861
killing process 29860
error: build of ‘/nix/store/g6g4gzqsln1scrg4jvi3giqmcjpc9hfq-nix-repl-1.10-57aeef0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9710
