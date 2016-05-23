From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Mon, 23 May 2016 09:45:44 +0000
Message-ID: <9903.c220935013@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-220935013
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer seems like Gentoo has no patches for kernel 4.6.
But I've done some research and found that build for kernel 4.6 can be fixed by

```
substituteInPlace common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c --replace page_cache_release put_page
substituteInPlace common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c --replace "get_user_pages(current, current->mm, " "get_user_pages("
```

Though driver is unusable. I get in logs

```
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_SYSINFO_PageSize (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_IsPageInHighMem (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_TestAndClearPageDirtyFlag (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_SEMAPHORE_Init (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_AtomicTestBit (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_GetGroupLeader (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_MEM_SmallBufferAlloc (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_UnlockUserPages (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KAS_Thread_Start (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_MsecToJiffes (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_LockUserPages (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KAS_SlabCache_Destroy (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_create_uuid (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_MEM_VerifyWriteAccess (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_PosixSecurityCapSetIPCLock (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KAS_Event_Clear (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_GetModuleParamString (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol kcl_vsnprintf (err 0)
May 23 12:26:50 master kernel: fglrx: Unknown symbol KCL_UninstallInterruptHandler (err 0)
May 23 12:26:50 master display-manager-start[900]: modprobe: ERROR: could not insert 'fglrx': Unknown symbol in module, or unknown parameter (see dmesg)
```
