From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: add vpnserver.settings option
Date: Fri, 04 Jun 2021 19:04:31 +0000
Message-ID: <72296.c854941961@nixpkgs.nixlore.dev>
In-Reply-To: <72296@nixpkgs.nixlore.dev>
References: <72296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72296#issuecomment-854941961
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solution around the custom data type `{type="byte"; value="aaaaaaaaaaaaaaaaaaaaaa==";}` fields is to just explicitly specify the `root.VirtualHUB.*.SecurityAccountDatabase.UserList.*.{AuthNtLmSecureHash,AuthPassword}` types and coerce them that way. Not sure if this works, if the type information specified in `options` can be translated to the data translation to config file.

```
src/Cedar/Client.c:		CfgAddByte(f, "HashedPassword", a->HashedPassword, SHA1_SIZE);
src/Cedar/Client.c:		CfgAddByte(f, "EncryptedPassword", b->Buf, b->Size);
src/Cedar/Client.c:			CfgAddByte(f, "ClientCert", b->Buf, b->Size);
src/Cedar/Client.c:			CfgAddByte(f, "ClientKey", b->Buf, b->Size);
src/Cedar/Client.c:			CfgAddByte(f, "ClientCert", b->Buf, b->Size);
src/Cedar/Client.c:	CfgAddByte(f, "ProxyPassword", b->Buf, b->Size);
src/Cedar/Client.c:	CfgAddByte(root, "EncryptedPassword", c->EncryptedPassword, SHA1_SIZE);
src/Cedar/Client.c:			CfgAddByte(cmsetting, "HashedPassword", s->HashedPassword, sizeof(s->HashedPassword));
src/Cedar/EtherLog.c:	CfgAddByte(root, "AdminPassword", e->HashedPassword, sizeof(e->HashedPassword));
src/Cedar/Nat.c:		CfgAddByte(root, "HashedPassword", n->HashedPassword, sizeof(n->HashedPassword));
src/Cedar/Server.c:			CfgAddByte(ddns_folder, "Key", s->DDnsClient->Key, SHA1_SIZE);
src/Cedar/Server.c:				CfgAddByte(f, "AuthPassword", password->HashedKey, sizeof(password->HashedKey));
src/Cedar/Server.c:					CfgAddByte(f, "AuthNtLmSecureHash", password->NtLmSecureHash, sizeof(password->NtLmSecureHash));
src/Cedar/Server.c:					CfgAddByte(f, "AuthSerial", rootcert->Serial->data, rootcert->Serial->size);
src/Cedar/Server.c:	CfgAddByte(f, "HashedPassword", h->HashedPassword, sizeof(h->HashedPassword));
src/Cedar/Server.c:	CfgAddByte(f, "SecurePassword", h->SecurePassword, sizeof(h->SecurePassword));
src/Cedar/Server.c:		CfgAddByte(f, "HashedPassword", s->HashedPassword, sizeof(s->HashedPassword));
src/Cedar/Server.c:			CfgAddByte(f, "MemberPassword", s->MemberPassword, SHA1_SIZE);
src/Mayaqua/Cfg.h:ITEM *CfgAddByte(FOLDER *f, char *name, void *buf, UINT size);
src/Mayaqua/Cfg.c:				CfgAddByte(current, name, tmp, size);
src/Mayaqua/Cfg.c:			CfgAddByte(f, name, buf, size);
src/Mayaqua/Cfg.c:	return CfgAddByte(f, name, b->Buf, b->Size);
src/Mayaqua/Cfg.c:ITEM *CfgAddByte(FOLDER *f, char *name, void *buf, UINT size)
```



Following up, this won't work *perfectly*. There are only a few places uses `byte` type, but there are quite a bit more places using `uint64`, which is impossible to differentiate from `uint` automatically. It doesn't look like `uint64` is used in many places that would want to be autoconfigured, though:
```
src/Cedar/Client.c:	a->CreateDateTime = CfgGetInt64(f, "CreateDateTime");
src/Cedar/Client.c:	a->UpdateDateTime = CfgGetInt64(f, "UpdateDateTime");
src/Cedar/Client.c:	a->LastConnectDateTime = CfgGetInt64(f, "LastConnectDateTime");
src/Cedar/Client.c:	c->Eraser = NewEraser(c->Logger, CfgGetInt64(config, "AutoDeleteCheckDiskFreeSpaceMin"));
src/Cedar/EtherLog.c:	e->AutoDeleteCheckDiskFreeSpaceMin = CfgGetInt64(root, "AutoDeleteCheckDiskFreeSpaceMin");
src/Cedar/Server.c:	created_time = CfgGetInt64(f, "CreatedTime");
src/Cedar/Server.c:	updated_time = CfgGetInt64(f, "UpdatedTime");
src/Cedar/Server.c:	expire_time = CfgGetInt64(f, "ExpireTime");
src/Cedar/Server.c:	last_login_time = CfgGetInt64(f, "LastLoginTime");
src/Cedar/Server.c:		h->LastCommTime = CfgGetInt64(f, "LastCommTime");
src/Cedar/Server.c:		h->LastLoginTime = CfgGetInt64(f, "LastLoginTime");
src/Cedar/Server.c:		h->CreatedTime = CfgGetInt64(f, "CreatedTime");
src/Cedar/Server.c:	SetMaxLogSize(CfgGetInt64(f, "LoggerMaxLogSize"));
src/Cedar/Server.c:		s->Eraser = NewEraser(s->Logger, CfgGetInt64(f, "AutoDeleteCheckDiskFreeSpaceMin"));
src/Cedar/Server.c:	e->BroadcastCount = CfgGetInt64(f, "BroadcastCount");
src/Cedar/Server.c:	e->BroadcastBytes = CfgGetInt64(f, "BroadcastBytes");
src/Cedar/Server.c:	e->UnicastCount = CfgGetInt64(f, "UnicastCount");
src/Cedar/Server.c:	e->UnicastBytes = CfgGetInt64(f, "UnicastBytes");
src/Mayaqua/Cfg.h:UINT64 CfgGetInt64(FOLDER *f, char *name);
src/Mayaqua/Cfg.c:UINT64 CfgGetInt64(FOLDER *f, char *name)
```
