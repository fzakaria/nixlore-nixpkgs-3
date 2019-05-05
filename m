From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Sun, 05 May 2019 11:17:59 +0000
Message-ID: <60943.c489416717@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-489416717
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 thanks a lot for your work, especially for upstreaming the patches!

However, there's already a WIP PR at https://github.com/NixOS/nixpkgs/pull/53120 - which is blocked on getting the virtualbox VM tests to work again.

I tried running the VM test based on your PR, however, they fail with a different error than there:

```
machine: must succeed: su - alice -c 'VBoxManage setextradata test2 VBoxInternal/PDM/HaltOnReset 1'                                                                                  
machine# VBoxManage: error: Could not launch a process for the machine 'simple' (VERR_FILE_NOT_FOUND)                                                                                
machine# VBoxManage: error: Details: code VBOX_E_IPRT_ERROR (0x80bb0005), component MachineWrap, interface IMachine, callee nsISupports                                              
machine# VBoxManage: error: Context: "LaunchVMProcess(a->session, sessionType.raw(), Bstr(strEnv).raw(), progress.asOutParam())" at line 726 of file VBoxManageMisc.cpp        
```
