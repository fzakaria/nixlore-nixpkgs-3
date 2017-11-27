From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tcl 8.6.4 has manpages in strange locations
Date: Mon, 27 Nov 2017 10:32:18 +0000
Message-ID: <32103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32103
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wkennington @vrthra 

```
philip@katara ~/c/w/c/s/containers (master) [1]> ls /nix/store/s95ybacqg9s9zyv3pxcx8zfdkb1dzrqq-tcl-8.6.4/man
man1  man3  mann
philip@katara ~/c/w/c/s/containers (master)> ls /nix/store/s95ybacqg9s9zyv3pxcx8zfdkb1dzrqq-tcl-8.6.4/share/man/
man3  mann
philip@katara ~/c/w/c/s/containers (master)> ls /nix/store/s95ybacqg9s9zyv3pxcx8zfdkb1dzrqq-tcl-8.6.4/share/man/mann
body.n.gz   configbody.n.gz  find.n.gz           itcldelegate.n.gz       itcloption.n.gz  local.n.gz    tdbc_connection.n.gz   tdbc.n.gz            tdbc_sqlite3.n.gz
class.n.gz  delete.n.gz      is.n.gz             itclextendedclass.n.gz  itclvars.n.gz    scope.n.gz    tdbc_mapSqlState.n.gz  tdbc_odbc.n.gz       tdbc_statement.n.gz
code.n.gz   ensemble.n.gz    itclcomponent.n.gz  itcl.n.gz               itclwidget.n.gz  sqlite3.n.gz  tdbc_mysql.n.gz        tdbc_resultset.n.gz  tdbc_tokenize.n.gz
philip@katara ~/c/w/c/s/containers (master)> ls /nix/store/s95ybacqg9s9zyv3pxcx8zfdkb1dzrqq-tcl-8.6.4/share/man/man3
Tdbc_Init.3.gz
philip@katara ~/c/w/c/s/containers (master)> ls /nix/store/s95ybacqg9s9zyv3pxcx8zfdkb1dzrqq-tcl-8.6.4/man/man3
attemptckalloc.3               Tcl_DiscardInterpState.3         Tcl_GetCommandFullName.3              Tcl_ListObjReplace.3             Tcl_SetEnsembleUnknownHandler.3
attemptckrealloc.3             Tcl_DiscardResult.3              Tcl_GetCommandInfo.3                  Tcl_LoadFile.3                   Tcl_SetErrno.3
ckalloc.3                      Tcl_DontCallWhenDeleted.3        Tcl_GetCommandInfoFromToken.3         Tcl_LogCommandInfo.3             Tcl_SetErrorCode.3
ckfree.3                       Tcl_DoOneEvent.3                 Tcl_GetCommandName.3                  Tcl_Main.3                       Tcl_SetErrorCodeVA.3
…
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32103
