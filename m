From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Sun, 16 Feb 2020 01:12:28 +0000
Message-ID: <64319.c586657680@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-586657680
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on current master is failing for me. I don't know about the details.
The only error I can see is
```
/build/include/llvm/ExecutionEngine/Orc/OrcRemoteTargetClient.h:722:26: error: could not convert '((llvm::orc::remote::OrcRemoteTargetClient<ChannelT>*)this)->callB<llvm::orc::remote::OrcRemoteTargetRPCAPI::ReadMem>(Src, Size)' from 'Expected<vector<unsigned char,allocator<unsigned char>>>' to 'Expected<vector<char,allocator<char>>>'                                                                                                                                                                                                               
  722 |     return callB<ReadMem>(Src, Size);                                                                                          
      |            ~~~~~~~~~~~~~~^~~~~~~~~~~                                                                                                                                                                                                                                         |                          |                                                                                                                                                                                                                                             
      |                          Expected<vector<unsigned char,allocator<unsigned char>>>       
```
