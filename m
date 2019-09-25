From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Wed, 25 Sep 2019 12:00:47 +0000
Message-ID: <69392.c534987953@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-534987953
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the patch, but building a simple app results in:
```
Microsoft (R) Build Engine version 16.3.0+0f4c62fea for .NET Core
Copyright (C) Microsoft Corporation. All rights reserved.

  Paket version 5.219.5
  The last restore is still up to date. Nothing left to do.
  Performance:
   - Runtime: 76 milliseconds
  Paket version 5.219.5
  Starting restore process.
  Performance:
   - Runtime: 1 second
  Restore completed in 247.95 ms for /home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj.
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018: The "ResolveAssemblyReference" task failed unexpectedly. [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018: System.TypeInitializationException: The type initializer for 'System.Runtime.Serialization.Formatters.Binary.Converter' threw an exception. [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:  ---> System.BadImageFormatException: Could not load file or assembly 'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'. The module was expected to contain an assembly manifest. [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018: File name: 'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089' [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Reflection.RuntimeAssembly.nLoad(AssemblyName fileName, String codeBase, RuntimeAssembly assemblyContext, StackCrawlMark& stackMark, Boolean throwOnFileNotFound, AssemblyLoadContext assemblyLoadContext) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Reflection.RuntimeAssembly.InternalLoadAssemblyName(AssemblyName assemblyRef, StackCrawlMark& stackMark, AssemblyLoadContext assemblyLoadContext) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Reflection.Assembly.Load(String assemblyString) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Runtime.Serialization.Formatters.Binary.Converter..cctor() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:  [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:  [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    --- End of inner exception stack trace --- [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Runtime.Serialization.Formatters.Binary.ObjectWriter.GetAssemblyId(WriteObjectInfo objectInfo) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Runtime.Serialization.Formatters.Binary.ObjectWriter.Serialize(Object graph, BinaryFormatterWriter serWriter, Boolean fCheck) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Runtime.Serialization.Formatters.Binary.BinaryFormatter.Serialize(Stream serializationStream, Object graph, Boolean check) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at System.Runtime.Serialization.Formatters.Binary.BinaryFormatter.Serialize(Stream serializationStream, Object graph) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at Microsoft.Build.Tasks.StateFileBase.SerializeCache(String stateFile, TaskLoggingHelper log) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at Microsoft.Build.Tasks.ResolveAssemblyReference.WriteStateFile() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at Microsoft.Build.Tasks.ResolveAssemblyReference.Execute(FileExists fileExists, DirectoryExists directoryExists, GetDirectories getDirectories, GetAssemblyName getAssemblyName, GetAssemblyMetadata getAssemblyMetadata, GetLastWriteTime getLastWriteTime, GetAssemblyRuntimeVersion getRuntimeVersion, GetAssemblyPathInGac getAssemblyPathInGac, IsWinMDFile isWinMDFile, ReadMachineTypeFromPEHeader readMachineTypeFromPEHeader) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at Microsoft.Build.Tasks.ResolveAssemblyReference.Execute() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Microsoft.Build.BackEnd.ITaskExecutionHost.Execute() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/cfch923fw25bk6fjgbp6xah5afad8w6d-dotnet-sdk-3.0.100/bin/sdk/3.0.100/Microsoft.Common.CurrentVersion.targets(2106,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(ITaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]

Build FAILED.
```
I get the same error with both `netcoreapp2.2` and `netcoreapp3.0`.

I also tried overriding `src` in the default dotnet-sdk nix expression using the 3.0.100 bundle. Using `netcoreapp2.2` it builds the app, but fails to run (missing 2.2 framework). Using `netcoreapp3.0` I get:
```
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018: The "CreateAppHost" task failed unexpectedly. [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018: System.UnauthorizedAccessException: Access to the path '/home/jonas/src/nix/iso/Gatherer/src/Server/obj/Debug/netcoreapp3.0/Server' is denied. [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:  ---> System.IO.IOException: Permission denied [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    --- End of inner exception stack trace --- [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Interop.ThrowExceptionForIoErrno(ErrorInfo errorInfo, String path, Boolean isDirectory, Func`2 errorRewriter) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String path, OpenFlags flags, Int32 mode) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at System.IO.FileStream.OpenHandle(FileMode mode, FileShare share, FileOptions options) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at System.IO.MemoryMappedFiles.MemoryMappedFile.CreateFromFile(String path, FileMode mode, String mapName, Int64 capacity, MemoryMappedFileAccess access) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at System.IO.MemoryMappedFiles.MemoryMappedFile.CreateFromFile(String path) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.NET.HostModel.AppHost.HostWriter.<>c__DisplayClass2_0.<CreateAppHost>g__RewriteAppHost|0() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.NET.HostModel.RetryUtil.RetryOnIOError(Action func) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.NET.HostModel.AppHost.HostWriter.CreateAppHost(String appHostSourceFilePath, String appHostDestinationFilePath, String appBinaryFilePath, Boolean windowsGraphicalUserInterface, String assemblyToCopyResorcesFrom) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.NET.Build.Tasks.CreateAppHost.ExecuteCore() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Microsoft.Build.BackEnd.ITaskExecutionHost.Execute() [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
/nix/store/4ghyqvqdv9mxbcgigy59hf5fgnj0jd0b-dotnet-sdk-3.0.100/sdk/3.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(370,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(ITaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/home/jonas/src/nix/iso/Gatherer/src/Server/Server.fsproj]
    0 Warning(s)
    1 Error(s)
```
The failure of `CreateAppHost` is perhaps related to #66618 and dotnet/cli#12234?

Under Windows everyting works.
