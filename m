From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql 11.1 -> 11.2 changes storage dir, breaks applications
Date: Thu, 21 Feb 2019 09:59:52 +0000
Message-ID: <56134.c465937375@nixpkgs.nixlore.dev>
In-Reply-To: <56134@nixpkgs.nixlore.dev>
References: <56134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56134#issuecomment-465937375
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running Quassel and Gitea with postgresql_11 pinned in my config. Last night the nixos-upgrade ran and updated from 11.1 to 11.2. After restarting, both Gitea and Quassel could not access their databases properly. 

For Gitea it just looked like the database was empty, all repositories and users were missing. I could not see any related messages in the log.

For Quassel, the log looked like this:
```
Feb 21 04:44:21 pbb4.pbb.lc systemd[1]: Started Quassel IRC client daemon.
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error] unhandled Error in QSqlQuery!
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                   last Query:
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:  SELECT value FROM coreinfo WHERE key = 'schemaversion'
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]               executed Query:
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:  SELECT value FROM coreinfo WHERE key = 'schemaversion'
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                 bound Values:
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                 Error Number: 42601
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                Error Message: ERROR:  syntax error at end of input
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: LINE 1: EXECUTE
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:                 ^
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: (42601) QPSQL: Unable to create query
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]               Driver Message: QPSQL: Unable to create query
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                   DB Message: ERROR:  syntax error at end of input
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: LINE 1: EXECUTE
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:                 ^
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: (42601)
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error] unhandled Error in QSqlQuery!
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                   last Query:
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:  SELECT MAX(version) FROM coreinfo
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]               executed Query:
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:  SELECT MAX(version) FROM coreinfo
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                 bound Values:
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                 Error Number: 42601
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                Error Message: ERROR:  syntax error at end of input
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: LINE 1: EXECUTE
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:                 ^
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: (42601) QPSQL: Unable to create query
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]               Driver Message: QPSQL: Unable to create query
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error]                   DB Message: ERROR:  syntax error at end of input
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: LINE 1: EXECUTE
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]:                 ^
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: (42601)
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Error] Storage Schema is missing!
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Info ] Core is currently not configured! Please connect with a Quassel Client for basic setup.
Feb 21 04:44:21 pbb4.pbb.lc quasselcore[25330]: 2019-02-21 04:44:21 [Info ] Listening for GUI clients on IPv4 0.0.0.0 port 4242 using protocol version 10
```
